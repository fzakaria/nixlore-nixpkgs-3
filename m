From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add enable_hangout_services_extension=true
Date: Fri, 16 Oct 2015 13:19:35 +0000
Message-ID: <10277.c148714726@nixpkgs.nixlore.dev>
In-Reply-To: <10277@nixpkgs.nixlore.dev>
References: <10277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10277#issuecomment-148714726
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this gyp variable was created specifically to be able to include these features in Chromium builds: https://code.google.com/p/chromium/issues/detail?id=343567
