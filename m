From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Concerning logs linked to networking.interfaces.<name?>.tempAddress
Date: Tue, 05 May 2020 08:22:01 +0000
Message-ID: <86761.c623922717@nixpkgs.nixlore.dev>
In-Reply-To: <86761@nixpkgs.nixlore.dev>
References: <86761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86761#issuecomment-623922717
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want a confirmation you can check the result of `sysctl net.ipv6.conf.eno1.use_tempaddr`: if it's 2 the setting was applied correctly.
