From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: limesurvey: file upload fails
Date: Wed, 02 Sep 2020 01:13:59 +0000
Message-ID: <86087.c685221696@nixpkgs.nixlore.dev>
In-Reply-To: <86087@nixpkgs.nixlore.dev>
References: <86087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86087#issuecomment-685221696
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After for banging my head on this for a few minutes I'm left to believe this **may** be a bug upstream. To validate it would be easiest to imperatively install and run through the source code. Something like [this](https://github.com/LimeSurvey/LimeSurvey/blob/62d9f87309d0b6d7731ac003408d501a6844b8a3/application/controllers/admin/themes.php#L248) may be the culprit...
