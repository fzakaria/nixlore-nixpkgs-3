From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt 5.7 / qt-installer-framework: Init at 2.0.3
Date: Thu, 09 Mar 2017 15:02:16 +0000
Message-ID: <23620.c285375389@nixpkgs.nixlore.dev>
In-Reply-To: <23620@nixpkgs.nixlore.dev>
References: <23620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23620#issuecomment-285375389
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you would like this module to be updated automatically, add it to `fetch.sh`; otherwise it will also be lost upon upgrading to Qt 5.8 (which is already in staging).
