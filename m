From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: Fix StartupWMClass
Date: Tue, 24 Mar 2020 15:06:03 +0000
Message-ID: <83274.c603293024@nixpkgs.nixlore.dev>
In-Reply-To: <83274@nixpkgs.nixlore.dev>
References: <83274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83274#issuecomment-603293024
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, quotes are valid characters to use within string values. They are useful for example when passing arguments containing space as part of [`Exec` key](unhttps://specifications.freedesktop.org/desktop-entry-spec/1.1/ar01s06.html).
