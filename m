From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: 3.20.1-01 -> 3.22.0-02
Date: Fri, 17 Apr 2020 07:21:05 +0000
Message-ID: <83988.c615087090@nixpkgs.nixlore.dev>
In-Reply-To: <83988@nixpkgs.nixlore.dev>
References: <83988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83988#issuecomment-615087090
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo @ma27 as I understand it the issue affects the version in 19.09. As it is a quite serious problem I believe it should be backported to 19.09

"Sonatype recommends that administrators running 3.21.2 and earlier upgrade immediately."

Additionally a Metasploit module was publicly released to exploit the issue so now it is really easy to do ( https://packetstormsecurity.com/files/157261/nexus_repo_manager_el_injection.rb.txt)
