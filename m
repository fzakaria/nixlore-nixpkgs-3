From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlusterFS python tools all have import errors
Date: Mon, 08 May 2017 19:47:19 +0000
Message-ID: <25620.c299971050@nixpkgs.nixlore.dev>
In-Reply-To: <25620@nixpkgs.nixlore.dev>
References: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620#issuecomment-299971050
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this case its likely best to use wrapProgram and set PYTHONPATH, not --prefix PYTHONPATH

@FRidh can you elaborate a bit why that is better? I am not very familiar with this.

Also, where can I read about `wrapPythonPrograms`?
