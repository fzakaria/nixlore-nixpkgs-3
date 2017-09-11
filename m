From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble rendering fonts in IntelliJ when using OpenJDK from nixpkgs
Date: Mon, 11 Sep 2017 15:26:21 +0000
Message-ID: <29151.c328565159@nixpkgs.nixlore.dev>
In-Reply-To: <29151@nixpkgs.nixlore.dev>
References: <29151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29151#issuecomment-328565159
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding step 2 in my last post, you can run `idea.sh` directly (same directory as `idea-ultimate` but not linked into path), which will run with the specified `IDEA_JDK` in the environment -  `idea-ultimate` doesn't work because it overwrites these variables
