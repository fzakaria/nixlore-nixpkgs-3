From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: Preserve pixbuf path in validate-icon
Date: Sat, 15 Jun 2019 05:03:23 +0000
Message-ID: <63122.c502335183@nixpkgs.nixlore.dev>
In-Reply-To: <63122@nixpkgs.nixlore.dev>
References: <63122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63122#issuecomment-502335183
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool.

Could you add `librsvg # for flatpak-validate-icon` to `buildInputs` anyway to make the dependency explicit?
