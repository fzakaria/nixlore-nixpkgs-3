From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish prints error on startup
Date: Wed, 08 Nov 2017 09:38:46 +0000
Message-ID: <30645.c342762743@nixpkgs.nixlore.dev>
In-Reply-To: <30645@nixpkgs.nixlore.dev>
References: <30645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30645#issuecomment-342762743
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that was the only error message I got on startup. Looks like a reasonable fix to just suppress the message, as there aren't any follow up errors on this AFAIK.
