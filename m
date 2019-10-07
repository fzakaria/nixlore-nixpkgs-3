From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monosat: Fix Linux build
Date: Mon, 07 Oct 2019 12:27:37 +0000
Message-ID: <63827.c538985921@nixpkgs.nixlore.dev>
In-Reply-To: <63827@nixpkgs.nixlore.dev>
References: <63827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63827#issuecomment-538985921
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a PR on the monosat repo to add an option to do a dynamically linked build only. If that gets merged I should be able to use that option for the Nix package. Would it not make sense to have that as a separate PR from this, since this is just fixing a currently broken build, whereas removing the static build is more of an improvement?
