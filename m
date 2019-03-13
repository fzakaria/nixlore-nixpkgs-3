From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $ guake: [ERROR] Unable to start Guake, missing mandatory dependency: Vte
Date: Wed, 13 Mar 2019 11:00:41 +0000
Message-ID: <57494.c472376345@nixpkgs.nixlore.dev>
In-Reply-To: <57494@nixpkgs.nixlore.dev>
References: <57494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57494#issuecomment-472376345
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `strictDeps = false;` to the package with a comment linking to #56943
