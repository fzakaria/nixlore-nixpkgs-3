From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openldap service not starting with extraConfig options
Date: Sun, 25 Jan 2015 20:11:21 +0000
Message-ID: <5960.c71390221@nixpkgs.nixlore.dev>
In-Reply-To: <5960@nixpkgs.nixlore.dev>
References: <5960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5960#issuecomment-71390221
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `directory` to something else: `directory /var/run/slapd`
