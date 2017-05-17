From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: restart doesn't work
Date: Wed, 17 May 2017 07:09:00 +0000
Message-ID: <25832.c302005226@nixpkgs.nixlore.dev>
In-Reply-To: <25832@nixpkgs.nixlore.dev>
References: <25832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25832#issuecomment-302005226
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't yet looked at the code, but the problem here is probably that the environment variables (PYTHONPATH in particular) aren't passed to the new process so it can't find the python modules it depends upon. I'll have a look later.
