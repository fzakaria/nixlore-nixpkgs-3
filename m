From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix runtime dependencies for virtualenvwrapper
Date: Thu, 24 Jul 2014 21:56:35 +0000
Message-ID: <3365.c50083844@nixpkgs.nixlore.dev>
In-Reply-To: <3365@nixpkgs.nixlore.dev>
References: <3365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3365#issuecomment-50083844
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

propagatedBuildInputs are build dependencies not runtime dependencies. The PR still applies?
