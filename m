From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add MAINTAINERS file + associated policy / tools
Date: Tue, 05 Apr 2016 10:16:44 +0000
Message-ID: <13602.c205743756@nixpkgs.nixlore.dev>
In-Reply-To: <13602@nixpkgs.nixlore.dev>
References: <13602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13602#issuecomment-205743756
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to push my proposal up again: Lets include the email adress of the maintainer as well. Binding via the github user name binds us too closely to the github infrastructure and I really don't like that.

**Benefits:**
- One can reach out to a maintainer without using the github infrastructure, which
  - Allows non-github users to propose patches
  - ask questions about a "subsystem" or package without need to create a github account

These points allow a reduction of the noise in our issue tracker. Keeping the mail address out does not even offer this possibility!

**Drawbacks**
- The file(s) is/are one line longer per maintainer.
