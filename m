From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passwd doesn't set the password in the installer.
Date: Thu, 15 Oct 2020 14:43:56 +0000
Message-ID: <7489.c709374217@nixpkgs.nixlore.dev>
In-Reply-To: <7489@nixpkgs.nixlore.dev>
References: <7489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7489#issuecomment-709374217
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The confusion should have been cleared with eaf98c7bcf12f5f211126eb82698b8c1e7b7a4d8.
The installer now tells the exact commands to run to set the password in case of a mismatch.
