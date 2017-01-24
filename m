From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible2: 2.2.0.0 -> 2.2.1.0
Date: Tue, 24 Jan 2017 09:11:57 +0000
Message-ID: <22056.c274748417@nixpkgs.nixlore.dev>
In-Reply-To: <22056@nixpkgs.nixlore.dev>
References: <22056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22056#issuecomment-274748417
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc, ~shouldn't we just patch the version for 2.2 for stable instead of changing too many things?~ misread your comment. Separate PR for stable: #22085

@FRidh, ```kargo``` imports ```amsible```. Checking kargo after the change, the script runs and the import path gets set correctly.
