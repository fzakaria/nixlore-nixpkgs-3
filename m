From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-router: init at 0.2.3
Date: Thu, 06 Dec 2018 16:06:48 +0000
Message-ID: <51445.c444925529@nixpkgs.nixlore.dev>
In-Reply-To: <51445@nixpkgs.nixlore.dev>
References: <51445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51445#issuecomment-444925529
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great thanks! You mean test kube-router itself? We've used kube-router in production for half a year now on our NixOS kubernetes cluster. Just been too busy to upstream the package. :) I believe @colemickens can tell a similar story.

As a separate PR some day, we might upstream our kube-router module for which we have a corresponding NixOS test as well.
