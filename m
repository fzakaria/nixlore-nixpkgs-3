From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ansible: add support for hcloud
Date: Mon, 14 Oct 2019 20:24:53 +0000
Message-ID: <71112.r301521316@nixpkgs.nixlore.dev>
In-Reply-To: <71112@nixpkgs.nixlore.dev>
References: <71112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71112#pullrequestreview-301521316
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about including all the plugins to the default installation... seems like it will eventually make the ansible closure huge. Might be worthwhile to just list the other needed packages alongside the ansible package when you're specifying the environment you  want to use the packages in.

@FRidh thoughts?
