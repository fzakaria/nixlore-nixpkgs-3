From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add enable_hangout_services_extension=true
Date: Thu, 08 Oct 2015 06:41:06 +0000
Message-ID: <10277.c146433939@nixpkgs.nixlore.dev>
In-Reply-To: <10277@nixpkgs.nixlore.dev>
References: <10277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10277#issuecomment-146433939
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`In common.gypi, the top definition of 'enable_hangout_services_extension%' can be ignored because at line 2448 has a check for whether you are building Chrome or Chromium. I suspect this has license implications so bare in mind you probably should not distribute your build of Chromium with Hangouts force-enabled.`
