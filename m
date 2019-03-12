From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $ guake: [ERROR] Unable to start Guake, missing mandatory dependency: Vte
Date: Tue, 12 Mar 2019 09:55:54 +0000
Message-ID: <57494.c471932000@nixpkgs.nixlore.dev>
In-Reply-To: <57494@nixpkgs.nixlore.dev>
References: <57494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57494#issuecomment-471932000
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #56943 for the cause. Putting `gobject-introspection` in `buildInput` should fix it for now.
