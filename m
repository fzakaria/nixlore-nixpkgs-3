From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: set an additional JAVA_HOME per major version
Date: Thu, 18 Jun 2020 06:58:13 +0000
Message-ID: <76699.c645820221@nixpkgs.nixlore.dev>
In-Reply-To: <76699@nixpkgs.nixlore.dev>
References: <76699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76699#issuecomment-645820221
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it contributes to promote non standard environments

i think there is a real need for a standard way to discover the available JDK's. There is no standard way to achieve this, and such a standard isn't going to materialize spontaneously - it should emerge from smaller experiments. This could be such a smaller experiment. 

> If it's for niche situations why this should be rolled out in general

I think one of the wonderful things of open source is that if someone cares enough about a certain niche, they can put in the work to have 'their' niche well-supported and contribute those improvements upstream. Having a single niche well-supported is of relatively little value, but accumulating and supporting many niches is an advantage for the project as a whole. Of course this has to be balanced against increased maintenance burden - but in this case I'd say that's pretty light.

Anyway, this PR has gained a conflict, closing for now.
