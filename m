From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Graphical installer for NixOS
Date: Wed, 19 Jun 2019 13:56:22 +0000
Message-ID: <21662.c503571850@nixpkgs.nixlore.dev>
In-Reply-To: <21662@nixpkgs.nixlore.dev>
References: <21662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21662#issuecomment-503571850
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> something i was also planning on with my idea was a `configuration.nix` editor that is aware of the syntax and the available options: https://www.youtube.com/watch?v=rIdPKzYTN-w
> 
> and also to be able to run the gui over http, so you could remotely configure a server

Generating form UIs from a spec has been explored in e.g. [`react-jsonschema-form`](https://mozilla-services.github.io/react-jsonschema-form/), in that case using JSON schema as a specification rather than Nix...
