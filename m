From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnap service: add 'verbose' config option
Date: Sun, 30 Apr 2017 20:20:48 +0000
Message-ID: <25353.c298254535@nixpkgs.nixlore.dev>
In-Reply-To: <25353@nixpkgs.nixlore.dev>
References: <25353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25353#issuecomment-298254535
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. We might even consider enabling it unconditionally. It all goes to the log anyway, so we're not inconveniencing anybody by increasing the verbosity, right?
