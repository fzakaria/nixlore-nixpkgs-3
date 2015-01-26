From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openldap service not starting with extraConfig options
Date: Mon, 26 Jan 2015 07:40:42 +0000
Message-ID: <5960.c71423421@nixpkgs.nixlore.dev>
In-Reply-To: <5960@nixpkgs.nixlore.dev>
References: <5960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5960#issuecomment-71423421
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`invalid path: No such file or directory`

I guess you have to create this directory with proper permissions. And yeah, I wouldn't use /var/run for databases.  ;-)
