From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running kde5 applications without kde as desktop manager
Date: Wed, 13 Apr 2016 07:30:30 +0000
Message-ID: <13715.c209275377@nixpkgs.nixlore.dev>
In-Reply-To: <13715@nixpkgs.nixlore.dev>
References: <13715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13715#issuecomment-209275377
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flosse, I'm not aware of downsides, but some considerations:
- If you launch some other app from within the kde5 application, it will also run with XDG_CURRENT_DESKTOP=kde
- I've just noticed that KCalc still has an issue with icons (error in console: Icon theme "breeze" not found).
