From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Java packages
Date: Tue, 14 Feb 2017 14:18:49 +0000
Message-ID: <20444.c279718737@nixpkgs.nixlore.dev>
In-Reply-To: <20444@nixpkgs.nixlore.dev>
References: <20444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20444#issuecomment-279718737
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found it actually depends on the artifact... Some are POM-only, most want JAR and POM but it is technically allowed to only use the JAR and leave the POM alone (i.e. if you want to avoid pulling transitive dependencies). By doing it this way, I just decided to give all the options :)
