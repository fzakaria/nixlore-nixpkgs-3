From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add more configure flag helpers
Date: Fri, 11 May 2018 15:43:02 +0000
Message-ID: <40363.c388402305@nixpkgs.nixlore.dev>
In-Reply-To: <40363@nixpkgs.nixlore.dev>
References: <40363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40363#issuecomment-388402305
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems fine, I think it would play better with currying to have the bool as last argument, but since the existing `enableFeature` already has an order, we should keep consistency.
