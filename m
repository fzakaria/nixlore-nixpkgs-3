From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init Limesuite, SoapySDR
Date: Thu, 15 Mar 2018 15:49:45 +0000
Message-ID: <37020.c373424544@nixpkgs.nixlore.dev>
In-Reply-To: <37020@nixpkgs.nixlore.dev>
References: <37020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37020#issuecomment-373424544
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you keep track of the SoapySDR plugins? Every application that wants to use the soapysdr backend needs to have (i) an environment variable set pointing to all plugin derivations or (ii) have all plugins need to be at a soapysdr compiled-in path.
