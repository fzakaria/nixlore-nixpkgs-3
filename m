From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Thu, 12 Oct 2017 01:25:52 +0000
Message-ID: <30289.c335993582@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-335993582
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back to the issue at hand... @kuznero How long did you wait until you have up on the container? I find that Docker swarm takes quite a bit of time to full start up RabbitMQ (in my test up to 3 minutes)
The test I just posted above seems to verify that it does (eventually) work.

Or am I missing something?
