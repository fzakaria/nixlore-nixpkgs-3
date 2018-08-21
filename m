From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/curator: init elasticsearch curator
Date: Tue, 21 Aug 2018 08:42:06 +0000
Message-ID: <44340.c414598124@nixpkgs.nixlore.dev>
In-Reply-To: <44340@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340#issuecomment-414598124
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk ok, I've fixed the `cfg.enable` thing. I've also added a test for curator, this just runs curator after the other tests and checks that the logstash index has been deleted. This index must have been created for the logstash queries to succeed. Can you run these tests because I have no access to a NixOS machine that isn't on AWS at the moment, and I suspect you are correct and that VMs aren't running correctly on AWS instances.
