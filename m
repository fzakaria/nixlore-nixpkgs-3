From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: 1.3.2 -> 1.5.0
Date: Tue, 02 May 2017 16:28:52 +0000
Message-ID: <25369.c298687559@nixpkgs.nixlore.dev>
In-Reply-To: <25369@nixpkgs.nixlore.dev>
References: <25369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25369#issuecomment-298687559
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the build computation-intensive? Because if it is IO-bound, I would advise `meta.hydraPlatforms=[];`
