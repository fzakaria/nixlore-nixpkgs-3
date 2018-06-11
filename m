From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dd-agent doesn't allow many config options
Date: Mon, 11 Jun 2018 07:42:49 +0000
Message-ID: <40980.c396151608@nixpkgs.nixlore.dev>
In-Reply-To: <40980@nixpkgs.nixlore.dev>
References: <40980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40980#issuecomment-396151608
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened PR #40399 with a new module for datadog-agent v6. This adds extensible config like in @Fuuzetsu's change but without breaking the dd-agent module API.
