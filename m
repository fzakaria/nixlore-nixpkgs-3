From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapPython: drop python suffixes
Date: Thu, 28 Apr 2016 18:01:30 +0000
Message-ID: <14900.c215511881@nixpkgs.nixlore.dev>
In-Reply-To: <14900@nixpkgs.nixlore.dev>
References: <14900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14900#issuecomment-215511881
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `Non-zero return code: -9.` to me sounds like the process got killed by signal 9. Which is what https://github.com/joblib/joblib/blob/master/joblib/testing.py#L54 seems to be doing if the subprocess doesn't finish in one second.
