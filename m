From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS don't use CPUs full potential
Date: Tue, 20 Aug 2019 22:28:09 +0000
Message-ID: <67113.c523219489@nixpkgs.nixlore.dev>
In-Reply-To: <67113@nixpkgs.nixlore.dev>
References: <67113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67113#issuecomment-523219489
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ironically, I had to disable power manager to avoid NixOS hanging (#59395) and run 2.7GHz mobile processor at 4.2GHz and I will be happy to slow it down to save battery time

Do a `sudo cpupower -c 0-7 frequency-set -u 2.7GHz`.
