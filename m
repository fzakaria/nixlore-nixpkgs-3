From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog version 6: datadog API keys are not being used/are empty.
Date: Thu, 30 Aug 2018 09:32:00 +0000
Message-ID: <45739.c417254821@nixpkgs.nixlore.dev>
In-Reply-To: <45739@nixpkgs.nixlore.dev>
References: <45739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45739#issuecomment-417254821
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I just discovered that too :)

IMHO, the datadog service should have an option named `use_nixops_deployment_keys` and then do the right thing.
