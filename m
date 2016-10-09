From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-facebook: init at 66ee77378d82
Date: Sun, 09 Oct 2016 15:46:42 +0000
Message-ID: <19362.c252494016@nixpkgs.nixlore.dev>
In-Reply-To: <19362@nixpkgs.nixlore.dev>
References: <19362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19362#issuecomment-252494016
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davorb that's strange, I can see the changes - are they still not visible on your view?
The `homepage` (`inherit (src.meta) homepage;`) attribute seems to be missing though.

The rest should be fine but I don't know what to do about the `version` attribute...
