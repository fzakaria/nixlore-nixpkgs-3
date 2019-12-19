From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container network interfaces dependency loop
Date: Thu, 19 Dec 2019 18:38:26 +0000
Message-ID: <75951.c567610689@nixpkgs.nixlore.dev>
In-Reply-To: <75951@nixpkgs.nixlore.dev>
References: <75951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75951#issuecomment-567610689
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code responsible for bringing up the host veth is currently in ExecStartPost and that's too late.
