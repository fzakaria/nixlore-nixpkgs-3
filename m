From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rack: 1.6.* -> 1.6.11, 2.0.* -> 2.0.6 (CVE-2018-16470, CVE-2018-16471)
Date: Tue, 06 Nov 2018 13:37:44 +0000
Message-ID: <49817.c436255025@nixpkgs.nixlore.dev>
In-Reply-To: <49817@nixpkgs.nixlore.dev>
References: <49817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49817#issuecomment-436255025
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote these instructions. They are useful to upgrade metasploit, but I don't think they would resolve the build error on their own because the HOME variable would be still not set during the build.
