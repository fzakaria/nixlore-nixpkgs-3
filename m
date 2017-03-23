From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm fails to start on 17.03, master
Date: Thu, 23 Mar 2017 23:51:45 +0000
Message-ID: <24246.c288894663@nixpkgs.nixlore.dev>
In-Reply-To: <24246@nixpkgs.nixlore.dev>
References: <24246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24246#issuecomment-288894663
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the test should actually finish after 900 times of ('check OCR' + 1 second sleep), which means at least 15 minutes (which I certainly didn't wait for :innocent:).  If you're doing a bisect this does seem much to slow, it'd probably be worth putting together a fast-fail test that checks for the QtQuick error or something.  Would that be useful? (Also, are you on IRC? :))
