From: "abangser" <abangser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop entry won't open bluejeans
Date: Fri, 01 May 2020 23:04:46 +0000
Message-ID: <86498.c622603986@nixpkgs.nixlore.dev>
In-Reply-To: <86498@nixpkgs.nixlore.dev>
References: <86498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86498#issuecomment-622603986
X-GitHub-Login: abangser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usual behaviour is to pop open a browser tab. I have both firefox and chromium installed via home-manager. Neither are being launched via the app. Seems there may be a fork in the road here...

1) What caused the initial install issue and is this an issue with my config or with the package?
2) Is the launch of the browser to complete SSO (in this case Google Apps SSO) supported?

I am happy to spin out the SSO one separately. So far I have tried with both Chromium and Firefox as well as by trying to signin on the web manually and then launch the app but it is not launched (again, this process works on my ubuntu machine).

Let me know what makes the most sense for you. Thanks agian!
