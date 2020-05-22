From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlbeautifier: init at 1.3.1
Date: Fri, 22 May 2020 12:42:37 +0000
Message-ID: <87928.c632671600@nixpkgs.nixlore.dev>
In-Reply-To: <87928@nixpkgs.nixlore.dev>
References: <87928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87928#issuecomment-632671600
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that:

- `nixpkgs-review pr 87928` works
- `[nix-shell:~/.cache/nixpkgs-review/pr-87928]$ htmlbeautifier --help` works
- the application works using : `[nix-shell:~/.cache/nixpkgs-review/pr-87928]$ htmlbeautifier < a.html > b.html` with sample files from https://github.com/threedaymonk/htmlbeautifier/blob/master/spec/documents_spec.rb
