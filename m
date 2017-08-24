From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: include test.support and test.regrtest
Date: Thu, 24 Aug 2017 17:02:06 +0000
Message-ID: <28540.c324695851@nixpkgs.nixlore.dev>
In-Reply-To: <28540@nixpkgs.nixlore.dev>
References: <28540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28540#issuecomment-324695851
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious to know why a third-party would use that code and would strongly recommend whoever uses that third-party code to complain there instead. That other distro's include it, they should decide for themselves. Now, I am very much for a vanilla as possible Python, as long as it doesn't cause any issues with reproducibility or closure size. This change seems to be fine regarding both aspects (1MB size increase should be okay).

Could you update the code to include/extend the commit explaining with a code comment what the files are for, and include a reference to this PR.
