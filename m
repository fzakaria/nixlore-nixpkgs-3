From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update dd agent
Date: Fri, 10 Mar 2017 16:38:55 +0000
Message-ID: <23682.c285718123@nixpkgs.nixlore.dev>
In-Reply-To: <23682@nixpkgs.nixlore.dev>
References: <23682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23682#issuecomment-285718123
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. I've pushed this to master. I made some minor changes in https://github.com/NixOS/nixpkgs/commit/35f9f63a39f24f8b7e68451d5860a74260b4e5f8. While in Nixpkgs we typically pass in individual packages, in the case of Python we pass the whole package set in order to prevent any accidental mixing.
