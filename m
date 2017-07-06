From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible strategy to resolve the neverending CoreFoundation purity woes on Darwin
Date: Thu, 06 Jul 2017 07:40:48 +0000
Message-ID: <24693.c313320846@nixpkgs.nixlore.dev>
In-Reply-To: <24693@nixpkgs.nixlore.dev>
References: <24693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24693#issuecomment-313320846
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some thinking i cannot think of any linking issues and why this shouldn't work. Since every part of our compile/link toolchain is a wrapper we can instruct it to do what we want. The only issue i would like to point is, what is the impact if some builds with our older pure CF headers but the newer linked CF has different symbols. Do you known any list of BC breaks in the apple docs for CF?
