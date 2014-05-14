From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: Add logFailures option for adding pam_tally to su
Date: Wed, 14 May 2014 16:09:29 +0000
Message-ID: <2644.c43101237@nixpkgs.nixlore.dev>
In-Reply-To: <2644@nixpkgs.nixlore.dev>
References: <2644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2644#issuecomment-43101237
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Login failures are already logged in the journal. However faillog and pam_tally tools can be used to lock down accounts, and also track a counter and they can reset this counter. It's not only logging.
