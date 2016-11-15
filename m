From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] service-wrapper: init at 16.04.0
Date: Tue, 15 Nov 2016 13:25:03 +0000
Message-ID: <20423.c260640155@nixpkgs.nixlore.dev>
In-Reply-To: <20423@nixpkgs.nixlore.dev>
References: <20423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20423#issuecomment-260640155
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Nice hints. We need these things in documentation.
I have totally rewritten the package description (put mainscript to separate file and use `substituteAll` and `runCommand`).
