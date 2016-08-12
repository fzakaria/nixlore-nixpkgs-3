From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yadm: init at 1.04
Date: Fri, 12 Aug 2016 21:06:48 +0000
Message-ID: <17247.c239559836@nixpkgs.nixlore.dev>
In-Reply-To: <17247@nixpkgs.nixlore.dev>
References: <17247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17247#issuecomment-239559836
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucas8 if git is a runtime dependency, then it could be useful to wrap the script with PATH and git on it, or propagated git as user env package. However this can be improved later if anybody wants to do it.
