From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] specialisation: replace nesting with named configurations
Date: Sat, 07 Mar 2020 20:14:25 +0000
Message-ID: <81848.r370786599@nixpkgs.nixlore.dev>
In-Reply-To: <81848@nixpkgs.nixlore.dev>
References: <81848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81848#pullrequestreview-370786599
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Named configurations would be great! I currently do something like this with `system.extraSystemBuilderCmds = "echo NAME > $out/child-description"`, but this is way nicer.
