From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker support
Date: Wed, 04 Jun 2014 11:00:46 +0000
Message-ID: <1088.c45077286@nixpkgs.nixlore.dev>
In-Reply-To: <1088@nixpkgs.nixlore.dev>
References: <1088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-45077286
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jumping in with a feature request: What is needed is automatic derivations
of apparmour/selinux configurations based on container contents.

Make apparmour/selinux configurations for a service into a monoid so that
for a container with multiple services, the required security combination
can be calculated.

On Wed, Jun 4, 2014 at 1:39 AM, Roger Qiu notifications@github.com wrote:

> Well if the current solutions isn't fundamentally different from what
> you're envisioning perhaps we work with or from existing solutions like
> disnix. But you'll have to write what is the limitations first before we
> can think of different solutions.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-45035100.
