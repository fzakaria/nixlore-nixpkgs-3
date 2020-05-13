From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirtd: polkit integration, security fixes
Date: Wed, 13 May 2020 12:50:53 +0000
Message-ID: <87576.c627961542@nixpkgs.nixlore.dev>
In-Reply-To: <87576@nixpkgs.nixlore.dev>
References: <87576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87576#issuecomment-627961542
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will merge this as it presents a security issue, where it is very easy to compromise nixos workstation running libvirtd. I am also using libvirt for some time with this configuration without any issues.
