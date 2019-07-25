From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services/unifi: http://localhost:8443 returns invalid response, binary string
Date: Thu, 25 Jul 2019 21:19:29 +0000
Message-ID: <65389.c515218608@nixpkgs.nixlore.dev>
In-Reply-To: <65389@nixpkgs.nixlore.dev>
References: <65389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65389#issuecomment-515218608
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tmplt Try to use the http port (8080). This will redirect to https.
