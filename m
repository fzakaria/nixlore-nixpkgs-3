From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use XQuartz on Darwin
Date: Wed, 23 Jul 2014 03:30:22 +0000
Message-ID: <3101.c49829217@nixpkgs.nixlore.dev>
In-Reply-To: <3101@nixpkgs.nixlore.dev>
References: <3101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3101#issuecomment-49829217
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thank you for reviewing this. In XQuartz's case, it seems to just be a build time dependency - it isn't dynamically linked to mesa. As for the other cases, I'm not really sure how they might be used on Darwin. (The mesa-darwin package was a pretty direct port from the MacPort's Portfile.)
