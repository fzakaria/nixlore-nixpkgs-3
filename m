From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: init at 2.0.14
Date: Mon, 05 Sep 2016 02:14:08 +0000
Message-ID: <18308.c244645096@nixpkgs.nixlore.dev>
In-Reply-To: <18308@nixpkgs.nixlore.dev>
References: <18308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18308#issuecomment-244645096
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build failed due to cmake on OSX. not sure where the problem is. libminizinc not having an OSX friendly cmake build file or the travis-ci setup not having an issue with cmake. Error could mean anything actually...
