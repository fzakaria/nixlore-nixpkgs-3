From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make "libc" overridable (like a normal library)
Date: Tue, 30 Oct 2018 20:33:31 +0000
Message-ID: <49481.c434459070@nixpkgs.nixlore.dev>
In-Reply-To: <49481@nixpkgs.nixlore.dev>
References: <49481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49481#issuecomment-434459070
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat! We will likely still want a way to check which libc is being used-- while we should avoid this where possible it's still needed in a number of places.  I'm not picky how this is addressed, perhaps a passthru on libc or something?
