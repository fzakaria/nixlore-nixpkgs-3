From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.soundcard: init at 0.3.3
Date: Fri, 27 Mar 2020 18:01:10 +0000
Message-ID: <83065.r383085072@nixpkgs.nixlore.dev>
In-Reply-To: <83065@nixpkgs.nixlore.dev>
References: <83065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83065#pullrequestreview-383085072
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this meant to be used as an application or python library? If it's a library, then you should patch, and not wrap the use of libpulseaudio
