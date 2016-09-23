From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop JDK 1.6 and 1.7
Date: Fri, 23 Sep 2016 22:30:13 +0000
Message-ID: <18878.c249317504@nixpkgs.nixlore.dev>
In-Reply-To: <18878@nixpkgs.nixlore.dev>
References: <18878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18878#issuecomment-249317504
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe similar to how we have `goPackages` and `nodePackages`, have an `unmaintainedPackages`, so that you have to qualify you want one of those? That would also cut down on the size of the list of packages in all-packages :)
