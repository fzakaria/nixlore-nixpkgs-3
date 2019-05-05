From: "Jake5319" <Jake5319@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 1548973 Hotfix (addons disabled due to expired intermediate certificate)
Date: Sun, 05 May 2019 14:28:05 +0000
Message-ID: <60916.c489431526@nixpkgs.nixlore.dev>
In-Reply-To: <60916@nixpkgs.nixlore.dev>
References: <60916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60916#issuecomment-489431526
X-GitHub-Login: Jake5319
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The googleapi link to intermediate hotfix as in OP, pops window "normandy.cdn.mozilla.net  Firefox prevented this site from asking you to install software on your computer"

Then if I resend url I get another popup "The add-on could not be downloaded because of a connection failure"

Any ideas?  

Edit: here is complete url with ++   h++ps://storage.googleapis.com/moz-fx-normandy-prod-addons/extensions/hotfix-update-xpi-intermediate@mozilla.com-1.0.2-signed.xpi

**browser console shows** 1557070136986	addons.xpi	WARN	Download of https://storage.googleapis.com/moz-fx-normandy-prod-addons/extensions/hotfix-update-xpi-intermediate%40mozilla.com-1.0.2-signed.xpi failed: [Exception... "Certificate issuer is not built-in."  nsresult: "0x80004004 (NS_ERROR_ABORT)"  location: "JS frame :: resource://gre/modules/CertUtils.jsm :: checkCert :: line 163"  data: no] Stack trace: checkCert()@resource://gre/modules/CertUtils.jsm:163
onStopRequest()@resource://gre/modules/addons/XPIInstall.jsm:2078
