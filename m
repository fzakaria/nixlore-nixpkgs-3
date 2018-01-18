From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: enable installation of localized editions
Date: Thu, 18 Jan 2018 16:58:05 +0000
Message-ID: <34014.c358710596@nixpkgs.nixlore.dev>
In-Reply-To: <34014@nixpkgs.nixlore.dev>
References: <34014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34014#issuecomment-358710596
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you plan to maintain this? If a new version comes out one would have to update both hashes. If I remember correctly, mathematica is quite a big download, and one would have to download all language versions. Perhaps we could fix versions per language, so mathematica-xx could be behind/ahead in version of mathematica-yy.

**edit:** they actually provide md5 hash on their site, but I don't see how can I change the download language
