From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugseverywhere: init at 1.1.1
Date: Wed, 23 Mar 2016 22:16:18 +0000
Message-ID: <14093.c200565345@nixpkgs.nixlore.dev>
In-Reply-To: <14093@nixpkgs.nixlore.dev>
References: <14093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14093#issuecomment-200565345
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please set `doCheck = false;` and include a note that tests have been disabled because none are included in the archive. It would be nice if you could ask upstream if they could include tests in future releases and include a link to the issue in the code.
