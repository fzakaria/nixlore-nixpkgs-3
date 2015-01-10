From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for Zoneminder
Date: Sat, 10 Jan 2015 15:45:11 +0000
Message-ID: <5005.c69460029@nixpkgs.nixlore.dev>
In-Reply-To: <5005@nixpkgs.nixlore.dev>
References: <5005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5005#issuecomment-69460029
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plan is to eventually provide a NixOS service for zoneminder, which writes a new config file with ZM_WEB_USER etc. settings that come from the system configuration (e.g. configuration.nix). All paths (log, images etc) will be configured by NixOS, not at zoneminder package build time. The nobody/nogroup thing is just a dummy default value.
