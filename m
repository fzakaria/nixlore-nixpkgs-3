From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 0.11.0 -> 0.14.0
Date: Sat, 05 Oct 2019 18:45:17 +0000
Message-ID: <70485.c538678139@nixpkgs.nixlore.dev>
In-Reply-To: <70485@nixpkgs.nixlore.dev>
References: <70485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70485#issuecomment-538678139
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix to be able to build `(pkgs.enableDebugging pkgs.google-cloud-cpp)` from https://github.com/NixOS/nixpkgs/pull/67769/commits/9576c843fd6d29db73973431289d2d2f1d8bac6f isn't necessary anymore.
