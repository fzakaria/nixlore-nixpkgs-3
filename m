From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: update to 0.1.1
Date: Sat, 16 May 2015 22:18:53 +0000
Message-ID: <7858.c102705355@nixpkgs.nixlore.dev>
In-Reply-To: <7858@nixpkgs.nixlore.dev>
References: <7858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7858#issuecomment-102705355
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, it's not that the zip files don't change, but that fetchzip extracts the zip files and _then_ calculates the hash (over the extracted files).
