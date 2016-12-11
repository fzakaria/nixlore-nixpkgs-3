From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless sky: init at 0.9.4
Date: Sun, 11 Dec 2016 11:54:59 +0000
Message-ID: <21010.c266277811@nixpkgs.nixlore.dev>
In-Reply-To: <21010@nixpkgs.nixlore.dev>
References: <21010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21010#issuecomment-266277811
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless you overrode settings like `allowBroken`, it should give an evaluation-time error, as `meta.plaftorms` of all transitive dependencies are checked.
