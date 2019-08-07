From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Wed, 07 Aug 2019 12:05:13 +0000
Message-ID: <65724.c519067158@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-519067158
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace it seems to be a good idea to export the correct variables in `preInstall`. I gave it a full test drive now and it builds succesfully. However, I still don't see it doing any tests, even with `doCheck = true;`.
